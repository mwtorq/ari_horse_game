import SceneKit
import UIKit

/// Soft HT SoftFiddlerCrabMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFiddlerCrabMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFejBlooms(on: root)
        addFejStems(on: root)
        addFejLeaves(on: root)
        addFejBees(on: root)
        addFejDew(on: root)
        addFejGrass(on: root)
        addFejButterfly(on: root)
        addFejStone(on: root)
        addFejSoil(on: root)
        addFejCloth(on: root)
        addFejBase(on: root)
        addFejShadow(on: root)
        polishSoftFiddlerCrabMossCrestMaterials(on: root)
    }

    private static func addFejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFiddlerCrabMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFejStems(on root: SCNNode) {
        if root.childNode(withName: "htFejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFiddlerCrabMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFiddlerCrabMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFejBees(on root: SCNNode) {
        if root.childNode(withName: "htFejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFiddlerCrabMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFejDew(on root: SCNNode) {
        if root.childNode(withName: "htFejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFiddlerCrabMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFejGrass(on root: SCNNode) {
        if root.childNode(withName: "htFejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFiddlerCrabMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFiddlerCrabMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFejStone(on root: SCNNode) {
        if root.childNode(withName: "htFejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFiddlerCrabMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFejSoil(on root: SCNNode) {
        if root.childNode(withName: "htFejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFiddlerCrabMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFejCloth(on root: SCNNode) {
        if root.childNode(withName: "htFejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFiddlerCrabMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFejBase(on root: SCNNode) {
        if root.childNode(withName: "htFejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFiddlerCrabMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFejShadow(on root: SCNNode) {
        if root.childNode(withName: "htFejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFejShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFiddlerCrabMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFiddlerCrabMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
