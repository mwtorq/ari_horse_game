import SceneKit
import UIKit

/// Soft HT SoftBootLegTrailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegTrailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSSBlooms(on: root)
        addHSSStems(on: root)
        addHSSLeaves(on: root)
        addHSSBees(on: root)
        addHSSDew(on: root)
        addHSSGrass(on: root)
        addHSSButterfly(on: root)
        addHSSStone(on: root)
        addHSSSoil(on: root)
        addHSSCloth(on: root)
        addHSSBase(on: root)
        addHSSShadow(on: root)
        polishSoftBootLegTrailMossCrestMaterials(on: root)
    }

    private static func addHSSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegTrailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSSStems(on root: SCNNode) {
        if root.childNode(withName: "htHSSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegTrailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegTrailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSSBees(on root: SCNNode) {
        if root.childNode(withName: "htHSSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegTrailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSSDew(on root: SCNNode) {
        if root.childNode(withName: "htHSSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegTrailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegTrailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegTrailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSSStone(on root: SCNNode) {
        if root.childNode(withName: "htHSSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegTrailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegTrailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegTrailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSSBase(on root: SCNNode) {
        if root.childNode(withName: "htHSSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegTrailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegTrailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegTrailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
