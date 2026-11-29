import SceneKit
import UIKit

/// Soft HT SoftOtoscopHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOtoscopHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJZBlooms(on: root)
        addCJZStems(on: root)
        addCJZLeaves(on: root)
        addCJZBees(on: root)
        addCJZDew(on: root)
        addCJZGrass(on: root)
        addCJZButterfly(on: root)
        addCJZStone(on: root)
        addCJZSoil(on: root)
        addCJZCloth(on: root)
        addCJZBase(on: root)
        addCJZShadow(on: root)
        polishSoftOtoscopHeadMossCrestMaterials(on: root)
    }

    private static func addCJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOtoscopHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJZStems(on root: SCNNode) {
        if root.childNode(withName: "htCJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOtoscopHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOtoscopHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJZBees(on root: SCNNode) {
        if root.childNode(withName: "htCJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOtoscopHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJZDew(on root: SCNNode) {
        if root.childNode(withName: "htCJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOtoscopHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOtoscopHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOtoscopHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJZStone(on root: SCNNode) {
        if root.childNode(withName: "htCJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOtoscopHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOtoscopHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOtoscopHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJZBase(on root: SCNNode) {
        if root.childNode(withName: "htCJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOtoscopHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOtoscopHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOtoscopHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
