import SceneKit
import UIKit

/// Soft HT SoftPenetratingOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPenetratingOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTIBlooms(on: root)
        addCTIStems(on: root)
        addCTILeaves(on: root)
        addCTIBees(on: root)
        addCTIDew(on: root)
        addCTIGrass(on: root)
        addCTIButterfly(on: root)
        addCTIStone(on: root)
        addCTISoil(on: root)
        addCTICloth(on: root)
        addCTIBase(on: root)
        addCTIShadow(on: root)
        polishSoftPenetratingOilMossCrestMaterials(on: root)
    }

    private static func addCTIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPenetratingOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTIStems(on root: SCNNode) {
        if root.childNode(withName: "htCTIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPenetratingOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPenetratingOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTIBees(on root: SCNNode) {
        if root.childNode(withName: "htCTIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPenetratingOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTIDew(on root: SCNNode) {
        if root.childNode(withName: "htCTIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPenetratingOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPenetratingOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPenetratingOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTIStone(on root: SCNNode) {
        if root.childNode(withName: "htCTIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPenetratingOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTISoil(on root: SCNNode) {
        if root.childNode(withName: "htCTISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPenetratingOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTICloth(on root: SCNNode) {
        if root.childNode(withName: "htCTICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPenetratingOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTIBase(on root: SCNNode) {
        if root.childNode(withName: "htCTIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPenetratingOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPenetratingOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPenetratingOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
