import SceneKit
import UIKit

/// Soft HT SoftPolishLynxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPolishLynxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPSBlooms(on: root)
        addBPSStems(on: root)
        addBPSLeaves(on: root)
        addBPSBees(on: root)
        addBPSDew(on: root)
        addBPSGrass(on: root)
        addBPSButterfly(on: root)
        addBPSStone(on: root)
        addBPSSoil(on: root)
        addBPSCloth(on: root)
        addBPSBase(on: root)
        addBPSShadow(on: root)
        polishSoftPolishLynxMossCrestMaterials(on: root)
    }

    private static func addBPSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPolishLynxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPSStems(on root: SCNNode) {
        if root.childNode(withName: "htBPSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPolishLynxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPolishLynxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPSBees(on root: SCNNode) {
        if root.childNode(withName: "htBPSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPolishLynxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPSDew(on root: SCNNode) {
        if root.childNode(withName: "htBPSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPolishLynxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPolishLynxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPolishLynxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPSStone(on root: SCNNode) {
        if root.childNode(withName: "htBPSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPolishLynxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPolishLynxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPolishLynxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPSBase(on root: SCNNode) {
        if root.childNode(withName: "htBPSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPolishLynxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPolishLynxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPolishLynxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
