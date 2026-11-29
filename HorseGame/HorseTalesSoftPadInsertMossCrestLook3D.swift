import SceneKit
import UIKit

/// Soft HT SoftPadInsertMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadInsertMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFMBlooms(on: root)
        addCFMStems(on: root)
        addCFMLeaves(on: root)
        addCFMBees(on: root)
        addCFMDew(on: root)
        addCFMGrass(on: root)
        addCFMButterfly(on: root)
        addCFMStone(on: root)
        addCFMSoil(on: root)
        addCFMCloth(on: root)
        addCFMBase(on: root)
        addCFMShadow(on: root)
        polishSoftPadInsertMossCrestMaterials(on: root)
    }

    private static func addCFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadInsertMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFMStems(on root: SCNNode) {
        if root.childNode(withName: "htCFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadInsertMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadInsertMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFMBees(on root: SCNNode) {
        if root.childNode(withName: "htCFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadInsertMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFMDew(on root: SCNNode) {
        if root.childNode(withName: "htCFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadInsertMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadInsertMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadInsertMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFMStone(on root: SCNNode) {
        if root.childNode(withName: "htCFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadInsertMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPadInsertMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPadInsertMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFMBase(on root: SCNNode) {
        if root.childNode(withName: "htCFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPadInsertMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPadInsertMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadInsertMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
