import SceneKit
import UIKit

/// Soft HT SoftRipSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRipSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCSBlooms(on: root)
        addDCSStems(on: root)
        addDCSLeaves(on: root)
        addDCSBees(on: root)
        addDCSDew(on: root)
        addDCSGrass(on: root)
        addDCSButterfly(on: root)
        addDCSStone(on: root)
        addDCSSoil(on: root)
        addDCSCloth(on: root)
        addDCSBase(on: root)
        addDCSShadow(on: root)
        polishSoftRipSawMossCrestMaterials(on: root)
    }

    private static func addDCSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRipSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCSStems(on root: SCNNode) {
        if root.childNode(withName: "htDCSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRipSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRipSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCSBees(on root: SCNNode) {
        if root.childNode(withName: "htDCSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRipSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCSDew(on root: SCNNode) {
        if root.childNode(withName: "htDCSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRipSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRipSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRipSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCSStone(on root: SCNNode) {
        if root.childNode(withName: "htDCSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRipSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRipSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRipSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCSBase(on root: SCNNode) {
        if root.childNode(withName: "htDCSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRipSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRipSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRipSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
