import SceneKit
import UIKit

/// Soft HT SoftEastwoodShrinkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEastwoodShrinkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUABlooms(on: root)
        addEUAStems(on: root)
        addEUALeaves(on: root)
        addEUABees(on: root)
        addEUADew(on: root)
        addEUAGrass(on: root)
        addEUAButterfly(on: root)
        addEUAStone(on: root)
        addEUASoil(on: root)
        addEUACloth(on: root)
        addEUABase(on: root)
        addEUAShadow(on: root)
        polishSoftEastwoodShrinkerMossCrestMaterials(on: root)
    }

    private static func addEUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEastwoodShrinkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUAStems(on root: SCNNode) {
        if root.childNode(withName: "htEUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEastwoodShrinkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEastwoodShrinkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUABees(on root: SCNNode) {
        if root.childNode(withName: "htEUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEastwoodShrinkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUADew(on root: SCNNode) {
        if root.childNode(withName: "htEUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEastwoodShrinkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEastwoodShrinkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEastwoodShrinkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUAStone(on root: SCNNode) {
        if root.childNode(withName: "htEUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEastwoodShrinkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUASoil(on root: SCNNode) {
        if root.childNode(withName: "htEUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEastwoodShrinkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUACloth(on root: SCNNode) {
        if root.childNode(withName: "htEUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEastwoodShrinkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUABase(on root: SCNNode) {
        if root.childNode(withName: "htEUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEastwoodShrinkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEastwoodShrinkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEastwoodShrinkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
