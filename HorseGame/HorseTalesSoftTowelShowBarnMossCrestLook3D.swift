import SceneKit
import UIKit

/// Soft HT SoftTowelShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTowelShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTDBlooms(on: root)
        addFTDStems(on: root)
        addFTDLeaves(on: root)
        addFTDBees(on: root)
        addFTDDew(on: root)
        addFTDGrass(on: root)
        addFTDButterfly(on: root)
        addFTDStone(on: root)
        addFTDSoil(on: root)
        addFTDCloth(on: root)
        addFTDBase(on: root)
        addFTDShadow(on: root)
        polishSoftTowelShowBarnMossCrestMaterials(on: root)
    }

    private static func addFTDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTowelShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTDStems(on root: SCNNode) {
        if root.childNode(withName: "htFTDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTowelShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTowelShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTDBees(on root: SCNNode) {
        if root.childNode(withName: "htFTDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTowelShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTDDew(on root: SCNNode) {
        if root.childNode(withName: "htFTDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTowelShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTowelShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTowelShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTDStone(on root: SCNNode) {
        if root.childNode(withName: "htFTDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTowelShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTowelShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTowelShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTDBase(on root: SCNNode) {
        if root.childNode(withName: "htFTDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTowelShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTowelShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTowelShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
