import SceneKit
import UIKit

/// Soft HT SoftFastenerKitAutoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFastenerKitAutoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESSBlooms(on: root)
        addESSStems(on: root)
        addESSLeaves(on: root)
        addESSBees(on: root)
        addESSDew(on: root)
        addESSGrass(on: root)
        addESSButterfly(on: root)
        addESSStone(on: root)
        addESSSoil(on: root)
        addESSCloth(on: root)
        addESSBase(on: root)
        addESSShadow(on: root)
        polishSoftFastenerKitAutoMossCrestMaterials(on: root)
    }

    private static func addESSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFastenerKitAutoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESSStems(on root: SCNNode) {
        if root.childNode(withName: "htESSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFastenerKitAutoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFastenerKitAutoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESSBees(on root: SCNNode) {
        if root.childNode(withName: "htESSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFastenerKitAutoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESSDew(on root: SCNNode) {
        if root.childNode(withName: "htESSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFastenerKitAutoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESSGrass(on root: SCNNode) {
        if root.childNode(withName: "htESSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFastenerKitAutoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFastenerKitAutoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESSStone(on root: SCNNode) {
        if root.childNode(withName: "htESSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFastenerKitAutoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESSSoil(on root: SCNNode) {
        if root.childNode(withName: "htESSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFastenerKitAutoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESSCloth(on root: SCNNode) {
        if root.childNode(withName: "htESSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFastenerKitAutoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESSBase(on root: SCNNode) {
        if root.childNode(withName: "htESSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFastenerKitAutoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESSShadow(on root: SCNNode) {
        if root.childNode(withName: "htESSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFastenerKitAutoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFastenerKitAutoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
