import SceneKit
import UIKit

/// Soft HT SoftTraceCarrierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTraceCarrierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWABlooms(on: root)
        addBWAStems(on: root)
        addBWALeaves(on: root)
        addBWABees(on: root)
        addBWADew(on: root)
        addBWAGrass(on: root)
        addBWAButterfly(on: root)
        addBWAStone(on: root)
        addBWASoil(on: root)
        addBWACloth(on: root)
        addBWABase(on: root)
        addBWAShadow(on: root)
        polishSoftTraceCarrierMossCrestMaterials(on: root)
    }

    private static func addBWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTraceCarrierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWAStems(on root: SCNNode) {
        if root.childNode(withName: "htBWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTraceCarrierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTraceCarrierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWABees(on root: SCNNode) {
        if root.childNode(withName: "htBWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTraceCarrierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWADew(on root: SCNNode) {
        if root.childNode(withName: "htBWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTraceCarrierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTraceCarrierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTraceCarrierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWAStone(on root: SCNNode) {
        if root.childNode(withName: "htBWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTraceCarrierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWASoil(on root: SCNNode) {
        if root.childNode(withName: "htBWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTraceCarrierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWACloth(on root: SCNNode) {
        if root.childNode(withName: "htBWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTraceCarrierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWABase(on root: SCNNode) {
        if root.childNode(withName: "htBWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTraceCarrierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTraceCarrierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTraceCarrierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
