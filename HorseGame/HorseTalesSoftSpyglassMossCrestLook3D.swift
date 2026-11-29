import SceneKit
import UIKit

/// Soft HT SoftSpyglassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpyglassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addItqBlooms(on: root)
        addItqStems(on: root)
        addItqLeaves(on: root)
        addItqBees(on: root)
        addItqDew(on: root)
        addItqGrass(on: root)
        addItqButterfly(on: root)
        addItqStone(on: root)
        addItqSoil(on: root)
        addItqCloth(on: root)
        addItqBase(on: root)
        addItqShadow(on: root)
        polishSoftSpyglassMossCrestMaterials(on: root)
    }

    private static func addItqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htItqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpyglassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItqStems(on root: SCNNode) {
        if root.childNode(withName: "htItqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpyglassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htItqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpyglassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addItqBees(on root: SCNNode) {
        if root.childNode(withName: "htItqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpyglassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItqDew(on root: SCNNode) {
        if root.childNode(withName: "htItqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpyglassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addItqGrass(on root: SCNNode) {
        if root.childNode(withName: "htItqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpyglassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addItqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htItqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpyglassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItqStone(on root: SCNNode) {
        if root.childNode(withName: "htItqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpyglassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItqSoil(on root: SCNNode) {
        if root.childNode(withName: "htItqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpyglassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItqCloth(on root: SCNNode) {
        if root.childNode(withName: "htItqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpyglassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItqBase(on root: SCNNode) {
        if root.childNode(withName: "htItqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpyglassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItqShadow(on root: SCNNode) {
        if root.childNode(withName: "htItqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpyglassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpyglassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
