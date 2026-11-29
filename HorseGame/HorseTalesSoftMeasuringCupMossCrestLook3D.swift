import SceneKit
import UIKit

/// Soft HT SoftMeasuringCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeasuringCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVIBlooms(on: root)
        addDVIStems(on: root)
        addDVILeaves(on: root)
        addDVIBees(on: root)
        addDVIDew(on: root)
        addDVIGrass(on: root)
        addDVIButterfly(on: root)
        addDVIStone(on: root)
        addDVISoil(on: root)
        addDVICloth(on: root)
        addDVIBase(on: root)
        addDVIShadow(on: root)
        polishSoftMeasuringCupMossCrestMaterials(on: root)
    }

    private static func addDVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeasuringCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVIStems(on root: SCNNode) {
        if root.childNode(withName: "htDVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeasuringCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeasuringCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVIBees(on root: SCNNode) {
        if root.childNode(withName: "htDVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeasuringCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVIDew(on root: SCNNode) {
        if root.childNode(withName: "htDVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeasuringCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeasuringCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeasuringCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVIStone(on root: SCNNode) {
        if root.childNode(withName: "htDVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeasuringCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVISoil(on root: SCNNode) {
        if root.childNode(withName: "htDVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMeasuringCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVICloth(on root: SCNNode) {
        if root.childNode(withName: "htDVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMeasuringCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVIBase(on root: SCNNode) {
        if root.childNode(withName: "htDVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMeasuringCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMeasuringCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeasuringCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
