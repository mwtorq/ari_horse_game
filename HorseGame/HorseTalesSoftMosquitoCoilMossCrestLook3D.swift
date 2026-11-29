import SceneKit
import UIKit

/// Soft HT SoftMosquitoCoilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMosquitoCoilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGABlooms(on: root)
        addBGAStems(on: root)
        addBGALeaves(on: root)
        addBGABees(on: root)
        addBGADew(on: root)
        addBGAGrass(on: root)
        addBGAButterfly(on: root)
        addBGAStone(on: root)
        addBGASoil(on: root)
        addBGACloth(on: root)
        addBGABase(on: root)
        addBGAShadow(on: root)
        polishSoftMosquitoCoilMossCrestMaterials(on: root)
    }

    private static func addBGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMosquitoCoilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGAStems(on root: SCNNode) {
        if root.childNode(withName: "htBGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMosquitoCoilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMosquitoCoilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGABees(on root: SCNNode) {
        if root.childNode(withName: "htBGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMosquitoCoilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGADew(on root: SCNNode) {
        if root.childNode(withName: "htBGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMosquitoCoilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMosquitoCoilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMosquitoCoilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGAStone(on root: SCNNode) {
        if root.childNode(withName: "htBGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMosquitoCoilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGASoil(on root: SCNNode) {
        if root.childNode(withName: "htBGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMosquitoCoilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGACloth(on root: SCNNode) {
        if root.childNode(withName: "htBGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMosquitoCoilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGABase(on root: SCNNode) {
        if root.childNode(withName: "htBGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMosquitoCoilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMosquitoCoilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMosquitoCoilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
