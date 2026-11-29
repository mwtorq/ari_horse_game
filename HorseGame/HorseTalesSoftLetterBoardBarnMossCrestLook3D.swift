import SceneKit
import UIKit

/// Soft HT SoftLetterBoardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLetterBoardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIRBlooms(on: root)
        addGIRStems(on: root)
        addGIRLeaves(on: root)
        addGIRBees(on: root)
        addGIRDew(on: root)
        addGIRGrass(on: root)
        addGIRButterfly(on: root)
        addGIRStone(on: root)
        addGIRSoil(on: root)
        addGIRCloth(on: root)
        addGIRBase(on: root)
        addGIRShadow(on: root)
        polishSoftLetterBoardBarnMossCrestMaterials(on: root)
    }

    private static func addGIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLetterBoardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIRStems(on root: SCNNode) {
        if root.childNode(withName: "htGIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLetterBoardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLetterBoardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIRBees(on root: SCNNode) {
        if root.childNode(withName: "htGIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLetterBoardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIRDew(on root: SCNNode) {
        if root.childNode(withName: "htGIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLetterBoardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLetterBoardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLetterBoardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIRStone(on root: SCNNode) {
        if root.childNode(withName: "htGIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLetterBoardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLetterBoardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLetterBoardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIRBase(on root: SCNNode) {
        if root.childNode(withName: "htGIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLetterBoardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLetterBoardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLetterBoardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
