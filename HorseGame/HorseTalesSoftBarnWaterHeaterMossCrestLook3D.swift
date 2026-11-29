import SceneKit
import UIKit

/// Soft HT SoftBarnWaterHeaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnWaterHeaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPYBlooms(on: root)
        addGPYStems(on: root)
        addGPYLeaves(on: root)
        addGPYBees(on: root)
        addGPYDew(on: root)
        addGPYGrass(on: root)
        addGPYButterfly(on: root)
        addGPYStone(on: root)
        addGPYSoil(on: root)
        addGPYCloth(on: root)
        addGPYBase(on: root)
        addGPYShadow(on: root)
        polishSoftBarnWaterHeaterMossCrestMaterials(on: root)
    }

    private static func addGPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnWaterHeaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPYStems(on root: SCNNode) {
        if root.childNode(withName: "htGPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnWaterHeaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnWaterHeaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPYBees(on root: SCNNode) {
        if root.childNode(withName: "htGPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnWaterHeaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPYDew(on root: SCNNode) {
        if root.childNode(withName: "htGPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnWaterHeaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnWaterHeaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnWaterHeaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPYStone(on root: SCNNode) {
        if root.childNode(withName: "htGPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnWaterHeaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnWaterHeaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnWaterHeaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPYBase(on root: SCNNode) {
        if root.childNode(withName: "htGPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnWaterHeaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnWaterHeaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnWaterHeaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
