import SceneKit
import UIKit

/// Soft HT SoftPassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWkwBlooms(on: root)
        addWkwStems(on: root)
        addWkwLeaves(on: root)
        addWkwBees(on: root)
        addWkwDew(on: root)
        addWkwGrass(on: root)
        addWkwButterfly(on: root)
        addWkwStone(on: root)
        addWkwSoil(on: root)
        addWkwCloth(on: root)
        addWkwBase(on: root)
        addWkwShadow(on: root)
        polishSoftPassMossCrestMaterials(on: root)
    }

    private static func addWkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkwStems(on root: SCNNode) {
        if root.childNode(withName: "htWkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWkwBees(on root: SCNNode) {
        if root.childNode(withName: "htWkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkwDew(on root: SCNNode) {
        if root.childNode(withName: "htWkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkwStone(on root: SCNNode) {
        if root.childNode(withName: "htWkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkwBase(on root: SCNNode) {
        if root.childNode(withName: "htWkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
