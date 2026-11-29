import SceneKit
import UIKit

/// Soft HT SoftDeGogueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeGogueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLUBlooms(on: root)
        addFLUStems(on: root)
        addFLULeaves(on: root)
        addFLUBees(on: root)
        addFLUDew(on: root)
        addFLUGrass(on: root)
        addFLUButterfly(on: root)
        addFLUStone(on: root)
        addFLUSoil(on: root)
        addFLUCloth(on: root)
        addFLUBase(on: root)
        addFLUShadow(on: root)
        polishSoftDeGogueBarnMossCrestMaterials(on: root)
    }

    private static func addFLUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeGogueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLUStems(on root: SCNNode) {
        if root.childNode(withName: "htFLUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeGogueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeGogueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLUBees(on root: SCNNode) {
        if root.childNode(withName: "htFLUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeGogueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLUDew(on root: SCNNode) {
        if root.childNode(withName: "htFLUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeGogueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeGogueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeGogueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLUStone(on root: SCNNode) {
        if root.childNode(withName: "htFLUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeGogueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeGogueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeGogueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLUBase(on root: SCNNode) {
        if root.childNode(withName: "htFLUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeGogueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeGogueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeGogueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
