import SceneKit
import UIKit

/// Soft HT SoftHomerLoftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHomerLoftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPIBlooms(on: root)
        addBPIStems(on: root)
        addBPILeaves(on: root)
        addBPIBees(on: root)
        addBPIDew(on: root)
        addBPIGrass(on: root)
        addBPIButterfly(on: root)
        addBPIStone(on: root)
        addBPISoil(on: root)
        addBPICloth(on: root)
        addBPIBase(on: root)
        addBPIShadow(on: root)
        polishSoftHomerLoftMossCrestMaterials(on: root)
    }

    private static func addBPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHomerLoftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPIStems(on root: SCNNode) {
        if root.childNode(withName: "htBPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHomerLoftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHomerLoftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPIBees(on root: SCNNode) {
        if root.childNode(withName: "htBPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHomerLoftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPIDew(on root: SCNNode) {
        if root.childNode(withName: "htBPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHomerLoftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHomerLoftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHomerLoftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPIStone(on root: SCNNode) {
        if root.childNode(withName: "htBPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHomerLoftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPISoil(on root: SCNNode) {
        if root.childNode(withName: "htBPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHomerLoftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPICloth(on root: SCNNode) {
        if root.childNode(withName: "htBPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHomerLoftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPIBase(on root: SCNNode) {
        if root.childNode(withName: "htBPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHomerLoftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHomerLoftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHomerLoftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
