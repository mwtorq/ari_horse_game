import SceneKit
import UIKit

/// Soft HT SoftGrackleNosebandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrackleNosebandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIWBlooms(on: root)
        addFIWStems(on: root)
        addFIWLeaves(on: root)
        addFIWBees(on: root)
        addFIWDew(on: root)
        addFIWGrass(on: root)
        addFIWButterfly(on: root)
        addFIWStone(on: root)
        addFIWSoil(on: root)
        addFIWCloth(on: root)
        addFIWBase(on: root)
        addFIWShadow(on: root)
        polishSoftGrackleNosebandMossCrestMaterials(on: root)
    }

    private static func addFIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrackleNosebandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIWStems(on root: SCNNode) {
        if root.childNode(withName: "htFIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrackleNosebandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrackleNosebandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIWBees(on root: SCNNode) {
        if root.childNode(withName: "htFIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrackleNosebandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIWDew(on root: SCNNode) {
        if root.childNode(withName: "htFIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrackleNosebandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrackleNosebandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrackleNosebandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIWStone(on root: SCNNode) {
        if root.childNode(withName: "htFIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrackleNosebandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrackleNosebandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrackleNosebandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIWBase(on root: SCNNode) {
        if root.childNode(withName: "htFIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrackleNosebandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrackleNosebandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrackleNosebandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
