import SceneKit
import UIKit

/// Soft HT SoftSoapBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoapBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQniBlooms(on: root)
        addQniStems(on: root)
        addQniLeaves(on: root)
        addQniBees(on: root)
        addQniDew(on: root)
        addQniGrass(on: root)
        addQniButterfly(on: root)
        addQniStone(on: root)
        addQniSoil(on: root)
        addQniCloth(on: root)
        addQniBase(on: root)
        addQniShadow(on: root)
        polishSoftSoapBarMossCrestMaterials(on: root)
    }

    private static func addQniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoapBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQniStems(on root: SCNNode) {
        if root.childNode(withName: "htQniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoapBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoapBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQniBees(on root: SCNNode) {
        if root.childNode(withName: "htQniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoapBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQniDew(on root: SCNNode) {
        if root.childNode(withName: "htQniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoapBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQniGrass(on root: SCNNode) {
        if root.childNode(withName: "htQniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoapBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoapBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQniStone(on root: SCNNode) {
        if root.childNode(withName: "htQniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoapBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQniSoil(on root: SCNNode) {
        if root.childNode(withName: "htQniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSoapBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQniCloth(on root: SCNNode) {
        if root.childNode(withName: "htQniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSoapBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQniBase(on root: SCNNode) {
        if root.childNode(withName: "htQniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSoapBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQniShadow(on root: SCNNode) {
        if root.childNode(withName: "htQniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQniShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSoapBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoapBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
