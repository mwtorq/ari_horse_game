import SceneKit
import UIKit

/// Soft HT SoftCoolerShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolerShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTOBlooms(on: root)
        addFTOStems(on: root)
        addFTOLeaves(on: root)
        addFTOBees(on: root)
        addFTODew(on: root)
        addFTOGrass(on: root)
        addFTOButterfly(on: root)
        addFTOStone(on: root)
        addFTOSoil(on: root)
        addFTOCloth(on: root)
        addFTOBase(on: root)
        addFTOShadow(on: root)
        polishSoftCoolerShowBarnMossCrestMaterials(on: root)
    }

    private static func addFTOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolerShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTOStems(on root: SCNNode) {
        if root.childNode(withName: "htFTOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolerShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolerShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTOBees(on root: SCNNode) {
        if root.childNode(withName: "htFTOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolerShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTODew(on root: SCNNode) {
        if root.childNode(withName: "htFTODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolerShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolerShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolerShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTOStone(on root: SCNNode) {
        if root.childNode(withName: "htFTOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolerShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoolerShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoolerShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTOBase(on root: SCNNode) {
        if root.childNode(withName: "htFTOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoolerShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoolerShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolerShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
