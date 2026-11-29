import SceneKit
import UIKit

/// Soft HT SoftMudBootsCampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMudBootsCampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWFBlooms(on: root)
        addFWFStems(on: root)
        addFWFLeaves(on: root)
        addFWFBees(on: root)
        addFWFDew(on: root)
        addFWFGrass(on: root)
        addFWFButterfly(on: root)
        addFWFStone(on: root)
        addFWFSoil(on: root)
        addFWFCloth(on: root)
        addFWFBase(on: root)
        addFWFShadow(on: root)
        polishSoftMudBootsCampMossCrestMaterials(on: root)
    }

    private static func addFWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMudBootsCampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWFStems(on root: SCNNode) {
        if root.childNode(withName: "htFWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMudBootsCampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMudBootsCampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWFBees(on root: SCNNode) {
        if root.childNode(withName: "htFWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMudBootsCampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWFDew(on root: SCNNode) {
        if root.childNode(withName: "htFWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMudBootsCampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMudBootsCampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMudBootsCampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWFStone(on root: SCNNode) {
        if root.childNode(withName: "htFWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMudBootsCampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMudBootsCampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMudBootsCampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWFBase(on root: SCNNode) {
        if root.childNode(withName: "htFWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMudBootsCampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMudBootsCampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMudBootsCampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
