import SceneKit
import UIKit

/// Soft HT SoftPipeStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPipeStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJPBlooms(on: root)
        addEJPStems(on: root)
        addEJPLeaves(on: root)
        addEJPBees(on: root)
        addEJPDew(on: root)
        addEJPGrass(on: root)
        addEJPButterfly(on: root)
        addEJPStone(on: root)
        addEJPSoil(on: root)
        addEJPCloth(on: root)
        addEJPBase(on: root)
        addEJPShadow(on: root)
        polishSoftPipeStandMossCrestMaterials(on: root)
    }

    private static func addEJPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPipeStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJPStems(on root: SCNNode) {
        if root.childNode(withName: "htEJPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPipeStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPipeStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJPBees(on root: SCNNode) {
        if root.childNode(withName: "htEJPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPipeStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJPDew(on root: SCNNode) {
        if root.childNode(withName: "htEJPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPipeStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPipeStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPipeStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJPStone(on root: SCNNode) {
        if root.childNode(withName: "htEJPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPipeStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPipeStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPipeStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJPBase(on root: SCNNode) {
        if root.childNode(withName: "htEJPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPipeStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPipeStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPipeStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
