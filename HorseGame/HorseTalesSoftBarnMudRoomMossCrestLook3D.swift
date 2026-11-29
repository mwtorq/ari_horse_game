import SceneKit
import UIKit

/// Soft HT SoftBarnMudRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnMudRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPFBlooms(on: root)
        addGPFStems(on: root)
        addGPFLeaves(on: root)
        addGPFBees(on: root)
        addGPFDew(on: root)
        addGPFGrass(on: root)
        addGPFButterfly(on: root)
        addGPFStone(on: root)
        addGPFSoil(on: root)
        addGPFCloth(on: root)
        addGPFBase(on: root)
        addGPFShadow(on: root)
        polishSoftBarnMudRoomMossCrestMaterials(on: root)
    }

    private static func addGPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnMudRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPFStems(on root: SCNNode) {
        if root.childNode(withName: "htGPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnMudRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnMudRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPFBees(on root: SCNNode) {
        if root.childNode(withName: "htGPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnMudRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPFDew(on root: SCNNode) {
        if root.childNode(withName: "htGPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnMudRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnMudRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnMudRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPFStone(on root: SCNNode) {
        if root.childNode(withName: "htGPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnMudRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnMudRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnMudRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPFBase(on root: SCNNode) {
        if root.childNode(withName: "htGPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnMudRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnMudRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnMudRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
