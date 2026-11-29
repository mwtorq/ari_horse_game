import SceneKit
import UIKit

/// Soft HT SoftBankJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBankJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZABlooms(on: root)
        addAZAStems(on: root)
        addAZALeaves(on: root)
        addAZABees(on: root)
        addAZADew(on: root)
        addAZAGrass(on: root)
        addAZAButterfly(on: root)
        addAZAStone(on: root)
        addAZASoil(on: root)
        addAZACloth(on: root)
        addAZABase(on: root)
        addAZAShadow(on: root)
        polishSoftBankJumpMossCrestMaterials(on: root)
    }

    private static func addAZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZABlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBankJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZAStems(on root: SCNNode) {
        if root.childNode(withName: "htAZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZAStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBankJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZALeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBankJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZABees(on root: SCNNode) {
        if root.childNode(withName: "htAZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZABees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBankJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZADew(on root: SCNNode) {
        if root.childNode(withName: "htAZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZADew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBankJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZAGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBankJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZAButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBankJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZAStone(on root: SCNNode) {
        if root.childNode(withName: "htAZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZAStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBankJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZASoil(on root: SCNNode) {
        if root.childNode(withName: "htAZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZASoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBankJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZACloth(on root: SCNNode) {
        if root.childNode(withName: "htAZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZACloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBankJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZABase(on root: SCNNode) {
        if root.childNode(withName: "htAZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZABase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBankJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZAShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBankJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBankJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
