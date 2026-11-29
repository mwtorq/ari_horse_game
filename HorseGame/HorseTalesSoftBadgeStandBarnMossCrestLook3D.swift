import SceneKit
import UIKit

/// Soft HT SoftBadgeStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNIBlooms(on: root)
        addJNIStems(on: root)
        addJNILeaves(on: root)
        addJNIBees(on: root)
        addJNIDew(on: root)
        addJNIGrass(on: root)
        addJNIButterfly(on: root)
        addJNIStone(on: root)
        addJNISoil(on: root)
        addJNICloth(on: root)
        addJNIBase(on: root)
        addJNIShadow(on: root)
        polishSoftBadgeStandBarnMossCrestMaterials(on: root)
    }

    private static func addJNIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNIStems(on root: SCNNode) {
        if root.childNode(withName: "htJNIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNIBees(on root: SCNNode) {
        if root.childNode(withName: "htJNIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNIDew(on root: SCNNode) {
        if root.childNode(withName: "htJNIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNIStone(on root: SCNNode) {
        if root.childNode(withName: "htJNIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNISoil(on root: SCNNode) {
        if root.childNode(withName: "htJNISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNICloth(on root: SCNNode) {
        if root.childNode(withName: "htJNICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNIBase(on root: SCNNode) {
        if root.childNode(withName: "htJNIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
