import SceneKit
import UIKit

/// Soft HT SoftTubeCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRYBlooms(on: root)
        addJRYStems(on: root)
        addJRYLeaves(on: root)
        addJRYBees(on: root)
        addJRYDew(on: root)
        addJRYGrass(on: root)
        addJRYButterfly(on: root)
        addJRYStone(on: root)
        addJRYSoil(on: root)
        addJRYCloth(on: root)
        addJRYBase(on: root)
        addJRYShadow(on: root)
        polishSoftTubeCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJRYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRYStems(on root: SCNNode) {
        if root.childNode(withName: "htJRYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRYBees(on root: SCNNode) {
        if root.childNode(withName: "htJRYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRYDew(on root: SCNNode) {
        if root.childNode(withName: "htJRYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRYStone(on root: SCNNode) {
        if root.childNode(withName: "htJRYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRYBase(on root: SCNNode) {
        if root.childNode(withName: "htJRYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTubeCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
