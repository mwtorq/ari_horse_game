import SceneKit
import UIKit

/// Soft HT SoftAirMattressBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirMattressBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWABlooms(on: root)
        addFWAStems(on: root)
        addFWALeaves(on: root)
        addFWABees(on: root)
        addFWADew(on: root)
        addFWAGrass(on: root)
        addFWAButterfly(on: root)
        addFWAStone(on: root)
        addFWASoil(on: root)
        addFWACloth(on: root)
        addFWABase(on: root)
        addFWAShadow(on: root)
        polishSoftAirMattressBarnMossCrestMaterials(on: root)
    }

    private static func addFWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirMattressBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWAStems(on root: SCNNode) {
        if root.childNode(withName: "htFWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirMattressBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirMattressBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWABees(on root: SCNNode) {
        if root.childNode(withName: "htFWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirMattressBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWADew(on root: SCNNode) {
        if root.childNode(withName: "htFWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirMattressBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirMattressBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirMattressBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWAStone(on root: SCNNode) {
        if root.childNode(withName: "htFWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirMattressBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWASoil(on root: SCNNode) {
        if root.childNode(withName: "htFWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAirMattressBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWACloth(on root: SCNNode) {
        if root.childNode(withName: "htFWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAirMattressBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWABase(on root: SCNNode) {
        if root.childNode(withName: "htFWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAirMattressBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAirMattressBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirMattressBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
