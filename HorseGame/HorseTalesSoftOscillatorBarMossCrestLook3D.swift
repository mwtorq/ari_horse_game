import SceneKit
import UIKit

/// Soft HT SoftOscillatorBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOscillatorBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNSBlooms(on: root)
        addDNSStems(on: root)
        addDNSLeaves(on: root)
        addDNSBees(on: root)
        addDNSDew(on: root)
        addDNSGrass(on: root)
        addDNSButterfly(on: root)
        addDNSStone(on: root)
        addDNSSoil(on: root)
        addDNSCloth(on: root)
        addDNSBase(on: root)
        addDNSShadow(on: root)
        polishSoftOscillatorBarMossCrestMaterials(on: root)
    }

    private static func addDNSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOscillatorBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNSStems(on root: SCNNode) {
        if root.childNode(withName: "htDNSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOscillatorBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOscillatorBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNSBees(on root: SCNNode) {
        if root.childNode(withName: "htDNSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOscillatorBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNSDew(on root: SCNNode) {
        if root.childNode(withName: "htDNSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOscillatorBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOscillatorBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOscillatorBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNSStone(on root: SCNNode) {
        if root.childNode(withName: "htDNSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOscillatorBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOscillatorBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOscillatorBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNSBase(on root: SCNNode) {
        if root.childNode(withName: "htDNSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOscillatorBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOscillatorBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOscillatorBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
