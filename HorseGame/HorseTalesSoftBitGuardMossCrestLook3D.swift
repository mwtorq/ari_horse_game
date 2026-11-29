import SceneKit
import UIKit

/// Soft HT SoftBitGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBHBlooms(on: root)
        addBBHStems(on: root)
        addBBHLeaves(on: root)
        addBBHBees(on: root)
        addBBHDew(on: root)
        addBBHGrass(on: root)
        addBBHButterfly(on: root)
        addBBHStone(on: root)
        addBBHSoil(on: root)
        addBBHCloth(on: root)
        addBBHBase(on: root)
        addBBHShadow(on: root)
        polishSoftBitGuardMossCrestMaterials(on: root)
    }

    private static func addBBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBHStems(on root: SCNNode) {
        if root.childNode(withName: "htBBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBHBees(on root: SCNNode) {
        if root.childNode(withName: "htBBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBHDew(on root: SCNNode) {
        if root.childNode(withName: "htBBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBHStone(on root: SCNNode) {
        if root.childNode(withName: "htBBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBHBase(on root: SCNNode) {
        if root.childNode(withName: "htBBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
