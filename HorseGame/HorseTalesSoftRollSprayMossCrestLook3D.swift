import SceneKit
import UIKit

/// Soft HT SoftRollSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSSBlooms(on: root)
        addJSSStems(on: root)
        addJSSLeaves(on: root)
        addJSSBees(on: root)
        addJSSDew(on: root)
        addJSSGrass(on: root)
        addJSSButterfly(on: root)
        addJSSStone(on: root)
        addJSSSoil(on: root)
        addJSSCloth(on: root)
        addJSSBase(on: root)
        addJSSShadow(on: root)
        polishSoftRollSprayMossCrestMaterials(on: root)
    }

    private static func addJSSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSSStems(on root: SCNNode) {
        if root.childNode(withName: "htJSSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSSBees(on root: SCNNode) {
        if root.childNode(withName: "htJSSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSSDew(on root: SCNNode) {
        if root.childNode(withName: "htJSSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSSStone(on root: SCNNode) {
        if root.childNode(withName: "htJSSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSSBase(on root: SCNNode) {
        if root.childNode(withName: "htJSSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
