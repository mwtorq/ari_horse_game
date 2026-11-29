import SceneKit
import UIKit

/// Soft HT SoftReinConchoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinConchoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUABlooms(on: root)
        addHUAStems(on: root)
        addHUALeaves(on: root)
        addHUABees(on: root)
        addHUADew(on: root)
        addHUAGrass(on: root)
        addHUAButterfly(on: root)
        addHUAStone(on: root)
        addHUASoil(on: root)
        addHUACloth(on: root)
        addHUABase(on: root)
        addHUAShadow(on: root)
        polishSoftReinConchoMossCrestMaterials(on: root)
    }

    private static func addHUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinConchoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUAStems(on root: SCNNode) {
        if root.childNode(withName: "htHUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinConchoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinConchoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUABees(on root: SCNNode) {
        if root.childNode(withName: "htHUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinConchoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUADew(on root: SCNNode) {
        if root.childNode(withName: "htHUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinConchoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinConchoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinConchoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUAStone(on root: SCNNode) {
        if root.childNode(withName: "htHUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinConchoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUASoil(on root: SCNNode) {
        if root.childNode(withName: "htHUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReinConchoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUACloth(on root: SCNNode) {
        if root.childNode(withName: "htHUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReinConchoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUABase(on root: SCNNode) {
        if root.childNode(withName: "htHUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReinConchoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReinConchoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinConchoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
