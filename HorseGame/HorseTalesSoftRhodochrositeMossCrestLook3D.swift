import SceneKit
import UIKit

/// Soft HT SoftRhodochrositeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRhodochrositeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIbqBlooms(on: root)
        addIbqStems(on: root)
        addIbqLeaves(on: root)
        addIbqBees(on: root)
        addIbqDew(on: root)
        addIbqGrass(on: root)
        addIbqButterfly(on: root)
        addIbqStone(on: root)
        addIbqSoil(on: root)
        addIbqCloth(on: root)
        addIbqBase(on: root)
        addIbqShadow(on: root)
        polishSoftRhodochrositeMossCrestMaterials(on: root)
    }

    private static func addIbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRhodochrositeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbqStems(on root: SCNNode) {
        if root.childNode(withName: "htIbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRhodochrositeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRhodochrositeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIbqBees(on root: SCNNode) {
        if root.childNode(withName: "htIbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRhodochrositeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbqDew(on root: SCNNode) {
        if root.childNode(withName: "htIbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRhodochrositeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htIbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRhodochrositeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRhodochrositeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbqStone(on root: SCNNode) {
        if root.childNode(withName: "htIbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRhodochrositeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htIbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRhodochrositeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htIbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRhodochrositeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbqBase(on root: SCNNode) {
        if root.childNode(withName: "htIbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRhodochrositeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htIbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRhodochrositeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRhodochrositeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
