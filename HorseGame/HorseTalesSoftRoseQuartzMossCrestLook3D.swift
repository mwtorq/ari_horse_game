import SceneKit
import UIKit

/// Soft HT SoftRoseQuartzMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoseQuartzMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYbqBlooms(on: root)
        addYbqStems(on: root)
        addYbqLeaves(on: root)
        addYbqBees(on: root)
        addYbqDew(on: root)
        addYbqGrass(on: root)
        addYbqButterfly(on: root)
        addYbqStone(on: root)
        addYbqSoil(on: root)
        addYbqCloth(on: root)
        addYbqBase(on: root)
        addYbqShadow(on: root)
        polishSoftRoseQuartzMossCrestMaterials(on: root)
    }

    private static func addYbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoseQuartzMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbqStems(on root: SCNNode) {
        if root.childNode(withName: "htYbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoseQuartzMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoseQuartzMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYbqBees(on root: SCNNode) {
        if root.childNode(withName: "htYbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoseQuartzMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbqDew(on root: SCNNode) {
        if root.childNode(withName: "htYbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoseQuartzMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htYbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoseQuartzMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoseQuartzMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbqStone(on root: SCNNode) {
        if root.childNode(withName: "htYbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoseQuartzMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htYbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoseQuartzMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htYbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoseQuartzMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbqBase(on root: SCNNode) {
        if root.childNode(withName: "htYbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoseQuartzMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htYbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoseQuartzMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoseQuartzMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
