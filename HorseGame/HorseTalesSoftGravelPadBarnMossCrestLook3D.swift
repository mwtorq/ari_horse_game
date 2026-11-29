import SceneKit
import UIKit

/// Soft HT SoftGravelPadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGravelPadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYUBlooms(on: root)
        addFYUStems(on: root)
        addFYULeaves(on: root)
        addFYUBees(on: root)
        addFYUDew(on: root)
        addFYUGrass(on: root)
        addFYUButterfly(on: root)
        addFYUStone(on: root)
        addFYUSoil(on: root)
        addFYUCloth(on: root)
        addFYUBase(on: root)
        addFYUShadow(on: root)
        polishSoftGravelPadBarnMossCrestMaterials(on: root)
    }

    private static func addFYUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGravelPadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYUStems(on root: SCNNode) {
        if root.childNode(withName: "htFYUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGravelPadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGravelPadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYUBees(on root: SCNNode) {
        if root.childNode(withName: "htFYUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGravelPadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYUDew(on root: SCNNode) {
        if root.childNode(withName: "htFYUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGravelPadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGravelPadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGravelPadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYUStone(on root: SCNNode) {
        if root.childNode(withName: "htFYUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGravelPadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGravelPadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGravelPadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYUBase(on root: SCNNode) {
        if root.childNode(withName: "htFYUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGravelPadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGravelPadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGravelPadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
