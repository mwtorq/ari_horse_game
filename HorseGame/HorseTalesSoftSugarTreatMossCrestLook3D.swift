import SceneKit
import UIKit

/// Soft HT SoftSugarTreatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSugarTreatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSSBlooms(on: root)
        addBSSStems(on: root)
        addBSSLeaves(on: root)
        addBSSBees(on: root)
        addBSSDew(on: root)
        addBSSGrass(on: root)
        addBSSButterfly(on: root)
        addBSSStone(on: root)
        addBSSSoil(on: root)
        addBSSCloth(on: root)
        addBSSBase(on: root)
        addBSSShadow(on: root)
        polishSoftSugarTreatMossCrestMaterials(on: root)
    }

    private static func addBSSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSugarTreatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSSStems(on root: SCNNode) {
        if root.childNode(withName: "htBSSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSugarTreatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSugarTreatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSSBees(on root: SCNNode) {
        if root.childNode(withName: "htBSSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSugarTreatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSSDew(on root: SCNNode) {
        if root.childNode(withName: "htBSSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSugarTreatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSugarTreatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSugarTreatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSSStone(on root: SCNNode) {
        if root.childNode(withName: "htBSSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSugarTreatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSugarTreatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSugarTreatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSSBase(on root: SCNNode) {
        if root.childNode(withName: "htBSSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSugarTreatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSugarTreatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSugarTreatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
