import SceneKit
import UIKit

/// Soft HT SoftAirCompressorWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirCompressorWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJIBlooms(on: root)
        addEJIStems(on: root)
        addEJILeaves(on: root)
        addEJIBees(on: root)
        addEJIDew(on: root)
        addEJIGrass(on: root)
        addEJIButterfly(on: root)
        addEJIStone(on: root)
        addEJISoil(on: root)
        addEJICloth(on: root)
        addEJIBase(on: root)
        addEJIShadow(on: root)
        polishSoftAirCompressorWeldMossCrestMaterials(on: root)
    }

    private static func addEJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirCompressorWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJIStems(on root: SCNNode) {
        if root.childNode(withName: "htEJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirCompressorWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirCompressorWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJIBees(on root: SCNNode) {
        if root.childNode(withName: "htEJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirCompressorWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJIDew(on root: SCNNode) {
        if root.childNode(withName: "htEJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirCompressorWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirCompressorWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirCompressorWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJIStone(on root: SCNNode) {
        if root.childNode(withName: "htEJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirCompressorWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJISoil(on root: SCNNode) {
        if root.childNode(withName: "htEJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAirCompressorWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJICloth(on root: SCNNode) {
        if root.childNode(withName: "htEJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAirCompressorWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJIBase(on root: SCNNode) {
        if root.childNode(withName: "htEJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAirCompressorWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAirCompressorWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirCompressorWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
