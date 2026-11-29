import SceneKit
import UIKit

/// Soft HT SoftCoachLampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoachLampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSfqBlooms(on: root)
        addSfqStems(on: root)
        addSfqLeaves(on: root)
        addSfqBees(on: root)
        addSfqDew(on: root)
        addSfqGrass(on: root)
        addSfqButterfly(on: root)
        addSfqStone(on: root)
        addSfqSoil(on: root)
        addSfqCloth(on: root)
        addSfqBase(on: root)
        addSfqShadow(on: root)
        polishSoftCoachLampMossCrestMaterials(on: root)
    }

    private static func addSfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoachLampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfqStems(on root: SCNNode) {
        if root.childNode(withName: "htSfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoachLampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoachLampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfqBees(on root: SCNNode) {
        if root.childNode(withName: "htSfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoachLampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfqDew(on root: SCNNode) {
        if root.childNode(withName: "htSfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoachLampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoachLampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoachLampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfqStone(on root: SCNNode) {
        if root.childNode(withName: "htSfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoachLampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoachLampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoachLampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfqBase(on root: SCNNode) {
        if root.childNode(withName: "htSfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoachLampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoachLampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoachLampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
