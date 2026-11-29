import SceneKit
import UIKit

/// Soft HT SoftHatboxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHatboxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVfqBlooms(on: root)
        addVfqStems(on: root)
        addVfqLeaves(on: root)
        addVfqBees(on: root)
        addVfqDew(on: root)
        addVfqGrass(on: root)
        addVfqButterfly(on: root)
        addVfqStone(on: root)
        addVfqSoil(on: root)
        addVfqCloth(on: root)
        addVfqBase(on: root)
        addVfqShadow(on: root)
        polishSoftHatboxMossCrestMaterials(on: root)
    }

    private static func addVfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHatboxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVfqStems(on root: SCNNode) {
        if root.childNode(withName: "htVfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHatboxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHatboxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVfqBees(on root: SCNNode) {
        if root.childNode(withName: "htVfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHatboxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVfqDew(on root: SCNNode) {
        if root.childNode(withName: "htVfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHatboxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htVfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHatboxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHatboxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVfqStone(on root: SCNNode) {
        if root.childNode(withName: "htVfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHatboxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htVfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatboxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htVfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatboxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVfqBase(on root: SCNNode) {
        if root.childNode(withName: "htVfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatboxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htVfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatboxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHatboxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
