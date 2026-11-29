import SceneKit
import UIKit

/// Soft HT SoftBlanketShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQFBlooms(on: root)
        addHQFStems(on: root)
        addHQFLeaves(on: root)
        addHQFBees(on: root)
        addHQFDew(on: root)
        addHQFGrass(on: root)
        addHQFButterfly(on: root)
        addHQFStone(on: root)
        addHQFSoil(on: root)
        addHQFCloth(on: root)
        addHQFBase(on: root)
        addHQFShadow(on: root)
        polishSoftBlanketShelfMossCrestMaterials(on: root)
    }

    private static func addHQFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQFStems(on root: SCNNode) {
        if root.childNode(withName: "htHQFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQFBees(on root: SCNNode) {
        if root.childNode(withName: "htHQFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQFDew(on root: SCNNode) {
        if root.childNode(withName: "htHQFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQFStone(on root: SCNNode) {
        if root.childNode(withName: "htHQFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQFBase(on root: SCNNode) {
        if root.childNode(withName: "htHQFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
