import SceneKit
import UIKit

/// Soft HT SoftBreechesClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIFBlooms(on: root)
        addIIFStems(on: root)
        addIIFLeaves(on: root)
        addIIFBees(on: root)
        addIIFDew(on: root)
        addIIFGrass(on: root)
        addIIFButterfly(on: root)
        addIIFStone(on: root)
        addIIFSoil(on: root)
        addIIFCloth(on: root)
        addIIFBase(on: root)
        addIIFShadow(on: root)
        polishSoftBreechesClockBarnMossCrestMaterials(on: root)
    }

    private static func addIIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIFStems(on root: SCNNode) {
        if root.childNode(withName: "htIIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIFBees(on root: SCNNode) {
        if root.childNode(withName: "htIIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIFDew(on root: SCNNode) {
        if root.childNode(withName: "htIIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIFStone(on root: SCNNode) {
        if root.childNode(withName: "htIIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIFBase(on root: SCNNode) {
        if root.childNode(withName: "htIIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreechesClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
