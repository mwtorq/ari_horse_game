import SceneKit
import UIKit

/// Soft HT SoftTumblerSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTumblerSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWABlooms(on: root)
        addDWAStems(on: root)
        addDWALeaves(on: root)
        addDWABees(on: root)
        addDWADew(on: root)
        addDWAGrass(on: root)
        addDWAButterfly(on: root)
        addDWAStone(on: root)
        addDWASoil(on: root)
        addDWACloth(on: root)
        addDWABase(on: root)
        addDWAShadow(on: root)
        polishSoftTumblerSetMossCrestMaterials(on: root)
    }

    private static func addDWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTumblerSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWAStems(on root: SCNNode) {
        if root.childNode(withName: "htDWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTumblerSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTumblerSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWABees(on root: SCNNode) {
        if root.childNode(withName: "htDWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTumblerSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWADew(on root: SCNNode) {
        if root.childNode(withName: "htDWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTumblerSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTumblerSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTumblerSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWAStone(on root: SCNNode) {
        if root.childNode(withName: "htDWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTumblerSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWASoil(on root: SCNNode) {
        if root.childNode(withName: "htDWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWACloth(on root: SCNNode) {
        if root.childNode(withName: "htDWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWABase(on root: SCNNode) {
        if root.childNode(withName: "htDWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTumblerSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
