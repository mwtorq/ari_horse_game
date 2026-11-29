import SceneKit
import UIKit

/// Soft HT SoftCoffinJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoffinJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNZBlooms(on: root)
        addFNZStems(on: root)
        addFNZLeaves(on: root)
        addFNZBees(on: root)
        addFNZDew(on: root)
        addFNZGrass(on: root)
        addFNZButterfly(on: root)
        addFNZStone(on: root)
        addFNZSoil(on: root)
        addFNZCloth(on: root)
        addFNZBase(on: root)
        addFNZShadow(on: root)
        polishSoftCoffinJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFNZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoffinJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNZStems(on root: SCNNode) {
        if root.childNode(withName: "htFNZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoffinJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoffinJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNZBees(on root: SCNNode) {
        if root.childNode(withName: "htFNZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoffinJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNZDew(on root: SCNNode) {
        if root.childNode(withName: "htFNZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoffinJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoffinJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoffinJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNZStone(on root: SCNNode) {
        if root.childNode(withName: "htFNZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoffinJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoffinJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoffinJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNZBase(on root: SCNNode) {
        if root.childNode(withName: "htFNZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoffinJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoffinJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoffinJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
