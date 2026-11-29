import SceneKit
import UIKit

/// Soft HT SoftTrailerDoorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerDoorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUFBlooms(on: root)
        addFUFStems(on: root)
        addFUFLeaves(on: root)
        addFUFBees(on: root)
        addFUFDew(on: root)
        addFUFGrass(on: root)
        addFUFButterfly(on: root)
        addFUFStone(on: root)
        addFUFSoil(on: root)
        addFUFCloth(on: root)
        addFUFBase(on: root)
        addFUFShadow(on: root)
        polishSoftTrailerDoorBarnMossCrestMaterials(on: root)
    }

    private static func addFUFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerDoorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUFStems(on root: SCNNode) {
        if root.childNode(withName: "htFUFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerDoorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerDoorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUFBees(on root: SCNNode) {
        if root.childNode(withName: "htFUFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerDoorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUFDew(on root: SCNNode) {
        if root.childNode(withName: "htFUFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerDoorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerDoorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerDoorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUFStone(on root: SCNNode) {
        if root.childNode(withName: "htFUFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerDoorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerDoorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerDoorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUFBase(on root: SCNNode) {
        if root.childNode(withName: "htFUFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerDoorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerDoorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerDoorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
