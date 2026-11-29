import SceneKit
import UIKit

/// Soft HT SoftAirHornMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirHornMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBLBlooms(on: root)
        addEBLStems(on: root)
        addEBLLeaves(on: root)
        addEBLBees(on: root)
        addEBLDew(on: root)
        addEBLGrass(on: root)
        addEBLButterfly(on: root)
        addEBLStone(on: root)
        addEBLSoil(on: root)
        addEBLCloth(on: root)
        addEBLBase(on: root)
        addEBLShadow(on: root)
        polishSoftAirHornMossCrestMaterials(on: root)
    }

    private static func addEBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirHornMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBLStems(on root: SCNNode) {
        if root.childNode(withName: "htEBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirHornMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirHornMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBLBees(on root: SCNNode) {
        if root.childNode(withName: "htEBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirHornMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBLDew(on root: SCNNode) {
        if root.childNode(withName: "htEBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirHornMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirHornMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirHornMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBLStone(on root: SCNNode) {
        if root.childNode(withName: "htEBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirHornMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAirHornMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAirHornMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBLBase(on root: SCNNode) {
        if root.childNode(withName: "htEBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAirHornMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAirHornMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirHornMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
