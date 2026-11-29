import SceneKit
import UIKit

/// Soft HT SoftBarnUmbrellaStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnUmbrellaStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPIBlooms(on: root)
        addGPIStems(on: root)
        addGPILeaves(on: root)
        addGPIBees(on: root)
        addGPIDew(on: root)
        addGPIGrass(on: root)
        addGPIButterfly(on: root)
        addGPIStone(on: root)
        addGPISoil(on: root)
        addGPICloth(on: root)
        addGPIBase(on: root)
        addGPIShadow(on: root)
        polishSoftBarnUmbrellaStandMossCrestMaterials(on: root)
    }

    private static func addGPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnUmbrellaStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPIStems(on root: SCNNode) {
        if root.childNode(withName: "htGPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnUmbrellaStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnUmbrellaStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPIBees(on root: SCNNode) {
        if root.childNode(withName: "htGPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnUmbrellaStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPIDew(on root: SCNNode) {
        if root.childNode(withName: "htGPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnUmbrellaStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnUmbrellaStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnUmbrellaStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPIStone(on root: SCNNode) {
        if root.childNode(withName: "htGPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnUmbrellaStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPISoil(on root: SCNNode) {
        if root.childNode(withName: "htGPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnUmbrellaStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPICloth(on root: SCNNode) {
        if root.childNode(withName: "htGPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnUmbrellaStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPIBase(on root: SCNNode) {
        if root.childNode(withName: "htGPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnUmbrellaStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnUmbrellaStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnUmbrellaStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
