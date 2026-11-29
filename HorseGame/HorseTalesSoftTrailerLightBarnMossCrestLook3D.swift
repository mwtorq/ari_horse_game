import SceneKit
import UIKit

/// Soft HT SoftTrailerLightBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerLightBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUUBlooms(on: root)
        addFUUStems(on: root)
        addFUULeaves(on: root)
        addFUUBees(on: root)
        addFUUDew(on: root)
        addFUUGrass(on: root)
        addFUUButterfly(on: root)
        addFUUStone(on: root)
        addFUUSoil(on: root)
        addFUUCloth(on: root)
        addFUUBase(on: root)
        addFUUShadow(on: root)
        polishSoftTrailerLightBarnMossCrestMaterials(on: root)
    }

    private static func addFUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerLightBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUUStems(on root: SCNNode) {
        if root.childNode(withName: "htFUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerLightBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerLightBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUUBees(on root: SCNNode) {
        if root.childNode(withName: "htFUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerLightBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUUDew(on root: SCNNode) {
        if root.childNode(withName: "htFUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerLightBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerLightBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerLightBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUUStone(on root: SCNNode) {
        if root.childNode(withName: "htFUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerLightBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerLightBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerLightBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUUBase(on root: SCNNode) {
        if root.childNode(withName: "htFUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerLightBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerLightBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerLightBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
