import SceneKit
import UIKit

/// Soft HT SoftWreathWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFOBlooms(on: root)
        addJFOStems(on: root)
        addJFOLeaves(on: root)
        addJFOBees(on: root)
        addJFODew(on: root)
        addJFOGrass(on: root)
        addJFOButterfly(on: root)
        addJFOStone(on: root)
        addJFOSoil(on: root)
        addJFOCloth(on: root)
        addJFOBase(on: root)
        addJFOShadow(on: root)
        polishSoftWreathWashBarnMossCrestMaterials(on: root)
    }

    private static func addJFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFOStems(on root: SCNNode) {
        if root.childNode(withName: "htJFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFOBees(on root: SCNNode) {
        if root.childNode(withName: "htJFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFODew(on root: SCNNode) {
        if root.childNode(withName: "htJFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFOStone(on root: SCNNode) {
        if root.childNode(withName: "htJFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFOBase(on root: SCNNode) {
        if root.childNode(withName: "htJFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
