import SceneKit
import UIKit

/// Soft HT SoftMedalDisplayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalDisplayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRFBlooms(on: root)
        addIRFStems(on: root)
        addIRFLeaves(on: root)
        addIRFBees(on: root)
        addIRFDew(on: root)
        addIRFGrass(on: root)
        addIRFButterfly(on: root)
        addIRFStone(on: root)
        addIRFSoil(on: root)
        addIRFCloth(on: root)
        addIRFBase(on: root)
        addIRFShadow(on: root)
        polishSoftMedalDisplayMossCrestMaterials(on: root)
    }

    private static func addIRFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalDisplayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRFStems(on root: SCNNode) {
        if root.childNode(withName: "htIRFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalDisplayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalDisplayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRFBees(on root: SCNNode) {
        if root.childNode(withName: "htIRFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalDisplayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRFDew(on root: SCNNode) {
        if root.childNode(withName: "htIRFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalDisplayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalDisplayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalDisplayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRFStone(on root: SCNNode) {
        if root.childNode(withName: "htIRFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalDisplayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalDisplayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalDisplayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRFBase(on root: SCNNode) {
        if root.childNode(withName: "htIRFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalDisplayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalDisplayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalDisplayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
