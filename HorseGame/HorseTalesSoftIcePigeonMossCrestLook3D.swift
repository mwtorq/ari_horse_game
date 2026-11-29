import SceneKit
import UIKit

/// Soft HT SoftIcePigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIcePigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPCBlooms(on: root)
        addBPCStems(on: root)
        addBPCLeaves(on: root)
        addBPCBees(on: root)
        addBPCDew(on: root)
        addBPCGrass(on: root)
        addBPCButterfly(on: root)
        addBPCStone(on: root)
        addBPCSoil(on: root)
        addBPCCloth(on: root)
        addBPCBase(on: root)
        addBPCShadow(on: root)
        polishSoftIcePigeonMossCrestMaterials(on: root)
    }

    private static func addBPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIcePigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPCStems(on root: SCNNode) {
        if root.childNode(withName: "htBPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIcePigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIcePigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPCBees(on root: SCNNode) {
        if root.childNode(withName: "htBPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIcePigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPCDew(on root: SCNNode) {
        if root.childNode(withName: "htBPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIcePigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIcePigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIcePigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPCStone(on root: SCNNode) {
        if root.childNode(withName: "htBPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIcePigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIcePigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIcePigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPCBase(on root: SCNNode) {
        if root.childNode(withName: "htBPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIcePigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIcePigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIcePigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
