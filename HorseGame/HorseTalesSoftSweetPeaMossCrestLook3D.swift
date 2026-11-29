import SceneKit
import UIKit

/// Soft HT SoftSweetPeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweetPeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEcqBlooms(on: root)
        addEcqStems(on: root)
        addEcqLeaves(on: root)
        addEcqBees(on: root)
        addEcqDew(on: root)
        addEcqGrass(on: root)
        addEcqButterfly(on: root)
        addEcqStone(on: root)
        addEcqSoil(on: root)
        addEcqCloth(on: root)
        addEcqBase(on: root)
        addEcqShadow(on: root)
        polishSoftSweetPeaMossCrestMaterials(on: root)
    }

    private static func addEcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweetPeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcqStems(on root: SCNNode) {
        if root.childNode(withName: "htEcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweetPeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweetPeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEcqBees(on root: SCNNode) {
        if root.childNode(withName: "htEcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweetPeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcqDew(on root: SCNNode) {
        if root.childNode(withName: "htEcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweetPeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htEcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweetPeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweetPeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcqStone(on root: SCNNode) {
        if root.childNode(withName: "htEcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweetPeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htEcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSweetPeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htEcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSweetPeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcqBase(on root: SCNNode) {
        if root.childNode(withName: "htEcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSweetPeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htEcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSweetPeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweetPeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
