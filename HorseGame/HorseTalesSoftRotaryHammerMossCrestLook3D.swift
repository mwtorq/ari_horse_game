import SceneKit
import UIKit

/// Soft HT SoftRotaryHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRotaryHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVIBlooms(on: root)
        addCVIStems(on: root)
        addCVILeaves(on: root)
        addCVIBees(on: root)
        addCVIDew(on: root)
        addCVIGrass(on: root)
        addCVIButterfly(on: root)
        addCVIStone(on: root)
        addCVISoil(on: root)
        addCVICloth(on: root)
        addCVIBase(on: root)
        addCVIShadow(on: root)
        polishSoftRotaryHammerMossCrestMaterials(on: root)
    }

    private static func addCVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRotaryHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVIStems(on root: SCNNode) {
        if root.childNode(withName: "htCVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRotaryHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRotaryHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVIBees(on root: SCNNode) {
        if root.childNode(withName: "htCVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRotaryHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVIDew(on root: SCNNode) {
        if root.childNode(withName: "htCVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRotaryHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRotaryHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRotaryHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVIStone(on root: SCNNode) {
        if root.childNode(withName: "htCVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRotaryHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVISoil(on root: SCNNode) {
        if root.childNode(withName: "htCVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRotaryHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVICloth(on root: SCNNode) {
        if root.childNode(withName: "htCVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRotaryHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVIBase(on root: SCNNode) {
        if root.childNode(withName: "htCVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRotaryHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRotaryHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRotaryHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
