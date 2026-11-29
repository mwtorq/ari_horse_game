import SceneKit
import UIKit

/// Soft HT SoftLipTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLZBlooms(on: root)
        addKLZStems(on: root)
        addKLZLeaves(on: root)
        addKLZBees(on: root)
        addKLZDew(on: root)
        addKLZGrass(on: root)
        addKLZButterfly(on: root)
        addKLZStone(on: root)
        addKLZSoil(on: root)
        addKLZCloth(on: root)
        addKLZBase(on: root)
        addKLZShadow(on: root)
        polishSoftLipTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKLZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLZStems(on root: SCNNode) {
        if root.childNode(withName: "htKLZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLZBees(on root: SCNNode) {
        if root.childNode(withName: "htKLZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLZDew(on root: SCNNode) {
        if root.childNode(withName: "htKLZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLZStone(on root: SCNNode) {
        if root.childNode(withName: "htKLZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLZBase(on root: SCNNode) {
        if root.childNode(withName: "htKLZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
