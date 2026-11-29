import SceneKit
import UIKit

/// Soft HT SoftAvensMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAvensMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHteBlooms(on: root)
        addHteStems(on: root)
        addHteLeaves(on: root)
        addHteBees(on: root)
        addHteDew(on: root)
        addHteGrass(on: root)
        addHteButterfly(on: root)
        addHteStone(on: root)
        addHteSoil(on: root)
        addHteCloth(on: root)
        addHteBase(on: root)
        addHteShadow(on: root)
        polishSoftAvensMossCrestMaterials(on: root)
    }

    private static func addHteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAvensMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHteStems(on root: SCNNode) {
        if root.childNode(withName: "htHteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAvensMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAvensMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHteBees(on root: SCNNode) {
        if root.childNode(withName: "htHteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAvensMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHteDew(on root: SCNNode) {
        if root.childNode(withName: "htHteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAvensMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHteGrass(on root: SCNNode) {
        if root.childNode(withName: "htHteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAvensMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAvensMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHteStone(on root: SCNNode) {
        if root.childNode(withName: "htHteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAvensMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHteSoil(on root: SCNNode) {
        if root.childNode(withName: "htHteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAvensMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHteCloth(on root: SCNNode) {
        if root.childNode(withName: "htHteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAvensMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHteBase(on root: SCNNode) {
        if root.childNode(withName: "htHteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAvensMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHteShadow(on root: SCNNode) {
        if root.childNode(withName: "htHteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHteShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAvensMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAvensMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
