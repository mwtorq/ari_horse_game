import SceneKit
import UIKit

/// Soft HT SoftBadgeRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMIBlooms(on: root)
        addJMIStems(on: root)
        addJMILeaves(on: root)
        addJMIBees(on: root)
        addJMIDew(on: root)
        addJMIGrass(on: root)
        addJMIButterfly(on: root)
        addJMIStone(on: root)
        addJMISoil(on: root)
        addJMICloth(on: root)
        addJMIBase(on: root)
        addJMIShadow(on: root)
        polishSoftBadgeRedBarnMossCrestMaterials(on: root)
    }

    private static func addJMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMIStems(on root: SCNNode) {
        if root.childNode(withName: "htJMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMIBees(on root: SCNNode) {
        if root.childNode(withName: "htJMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMIDew(on root: SCNNode) {
        if root.childNode(withName: "htJMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMIStone(on root: SCNNode) {
        if root.childNode(withName: "htJMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMISoil(on root: SCNNode) {
        if root.childNode(withName: "htJMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMICloth(on root: SCNNode) {
        if root.childNode(withName: "htJMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMIBase(on root: SCNNode) {
        if root.childNode(withName: "htJMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
