import SceneKit
import UIKit

/// Soft HT SoftCowbirdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCowbirdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIABlooms(on: root)
        addBIAStems(on: root)
        addBIALeaves(on: root)
        addBIABees(on: root)
        addBIADew(on: root)
        addBIAGrass(on: root)
        addBIAButterfly(on: root)
        addBIAStone(on: root)
        addBIASoil(on: root)
        addBIACloth(on: root)
        addBIABase(on: root)
        addBIAShadow(on: root)
        polishSoftCowbirdMossCrestMaterials(on: root)
    }

    private static func addBIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCowbirdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIAStems(on root: SCNNode) {
        if root.childNode(withName: "htBIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCowbirdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCowbirdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIABees(on root: SCNNode) {
        if root.childNode(withName: "htBIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCowbirdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIADew(on root: SCNNode) {
        if root.childNode(withName: "htBIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCowbirdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCowbirdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCowbirdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIAStone(on root: SCNNode) {
        if root.childNode(withName: "htBIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCowbirdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIASoil(on root: SCNNode) {
        if root.childNode(withName: "htBIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCowbirdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIACloth(on root: SCNNode) {
        if root.childNode(withName: "htBIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCowbirdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIABase(on root: SCNNode) {
        if root.childNode(withName: "htBIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCowbirdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCowbirdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCowbirdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
