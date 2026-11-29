import SceneKit
import UIKit

/// Soft HT SoftGardenKneelerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGardenKneelerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTMBlooms(on: root)
        addDTMStems(on: root)
        addDTMLeaves(on: root)
        addDTMBees(on: root)
        addDTMDew(on: root)
        addDTMGrass(on: root)
        addDTMButterfly(on: root)
        addDTMStone(on: root)
        addDTMSoil(on: root)
        addDTMCloth(on: root)
        addDTMBase(on: root)
        addDTMShadow(on: root)
        polishSoftGardenKneelerMossCrestMaterials(on: root)
    }

    private static func addDTMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGardenKneelerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTMStems(on root: SCNNode) {
        if root.childNode(withName: "htDTMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGardenKneelerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGardenKneelerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTMBees(on root: SCNNode) {
        if root.childNode(withName: "htDTMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGardenKneelerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTMDew(on root: SCNNode) {
        if root.childNode(withName: "htDTMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGardenKneelerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGardenKneelerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGardenKneelerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTMStone(on root: SCNNode) {
        if root.childNode(withName: "htDTMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGardenKneelerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGardenKneelerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGardenKneelerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTMBase(on root: SCNNode) {
        if root.childNode(withName: "htDTMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGardenKneelerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGardenKneelerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGardenKneelerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
