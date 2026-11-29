import SceneKit
import UIKit

/// Soft HT SoftMirrorShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMirrorShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTEBlooms(on: root)
        addFTEStems(on: root)
        addFTELeaves(on: root)
        addFTEBees(on: root)
        addFTEDew(on: root)
        addFTEGrass(on: root)
        addFTEButterfly(on: root)
        addFTEStone(on: root)
        addFTESoil(on: root)
        addFTECloth(on: root)
        addFTEBase(on: root)
        addFTEShadow(on: root)
        polishSoftMirrorShowBarnMossCrestMaterials(on: root)
    }

    private static func addFTEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMirrorShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTEStems(on root: SCNNode) {
        if root.childNode(withName: "htFTEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMirrorShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMirrorShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTEBees(on root: SCNNode) {
        if root.childNode(withName: "htFTEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMirrorShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTEDew(on root: SCNNode) {
        if root.childNode(withName: "htFTEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMirrorShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMirrorShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMirrorShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTEStone(on root: SCNNode) {
        if root.childNode(withName: "htFTEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMirrorShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTESoil(on root: SCNNode) {
        if root.childNode(withName: "htFTESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMirrorShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTECloth(on root: SCNNode) {
        if root.childNode(withName: "htFTECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMirrorShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTEBase(on root: SCNNode) {
        if root.childNode(withName: "htFTEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMirrorShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMirrorShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMirrorShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
